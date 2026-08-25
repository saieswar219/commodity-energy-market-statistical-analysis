import streamlit as st
import pandas as pd
import numpy as np
from scipy.stats import gaussian_kde

# PAGE CONFIGURATION
st.set_page_config(
    page_title="Commodity & Energy Statistical Analyzer",
    page_icon="📊",
    layout="wide"
)

# TITLE
st.title("📊 Commodity & Energy Statistical Analyzer")
st.markdown(
    "### Interactive Statistical EDA Dashboard"
)
st.caption(
    "Explore central tendency, dispersion, skewness, kurtosis, "
    "and distributions across commodity and energy market variables."
)

# LOAD DATA
FILE_PATH = "Data set (2).xlsx"
try:
    data = pd.read_excel(FILE_PATH)

except FileNotFoundError:
    st.error(
        "Data set (2).xlsx was not found. "
        "Make sure it is inside the dashboard folder."
    )
    st.stop()

# IDENTIFY NUMERIC VARIABLES
numeric_columns = data.select_dtypes(include="number").columns.tolist()

# DATASET OVERVIEW
st.subheader("Dataset Overview")
col1, col2, col3 = st.columns(3)
with col1:
    st.metric(
        "Total Records",
        f"{data.shape[0]:,}"
    )

with col2:
    st.metric(
        "Total Columns",
        data.shape[1]
    )

with col3:
    st.metric(
        "Numeric Variables",
        len(numeric_columns)
    )

# ============================================================
# VARIABLE SELECTION
# ============================================================

# ============================================================
# SIDEBAR
# ============================================================

st.sidebar.title("📊 Analysis Controls")

st.sidebar.markdown(
    "Select a market variable to perform interactive statistical analysis."
)

selected_variable = st.sidebar.selectbox(
    "Select Numeric Variable",
    numeric_columns
)

st.sidebar.markdown("---")

st.sidebar.info(
    "The dashboard calculates the required statistical measures "
    "directly from the source dataset."
)

# ============================================================
# SELECTED DATA
# ============================================================

selected_data = data[selected_variable].dropna()

# ============================================================
# STATISTICAL CALCULATIONS
# ============================================================

mean_value = selected_data.mean()

median_value = selected_data.median()

mode_values = selected_data.mode()

if len(mode_values) > 0:
    mode_value = mode_values.iloc[0]
else:
    mode_value = np.nan

variance_value = selected_data.var()

std_value = selected_data.std()

range_value = selected_data.max() - selected_data.min()

skewness_value = selected_data.skew()

kurtosis_value = selected_data.kurt()

# ============================================================
# STATISTICAL RESULTS
# ============================================================

st.subheader(f"Statistical Analysis — {selected_variable}")

st.caption(
    f"Analysis based on {len(selected_data):,} valid observations."
)

row1_col1, row1_col2, row1_col3, row1_col4 = st.columns(4)

with row1_col1:
    st.metric("Mean", f"{mean_value:,.4f}")

with row1_col2:
    st.metric("Median", f"{median_value:,.4f}")

with row1_col3:
    st.metric("Mode", f"{mode_value:,.4f}")

with row1_col4:
    st.metric("Variance", f"{variance_value:,.4f}")

row2_col1, row2_col2, row2_col3, row2_col4 = st.columns(4)

with row2_col1:
    st.metric("Standard Deviation", f"{std_value:,.4f}")

with row2_col2:
    st.metric("Range", f"{range_value:,.4f}")

with row2_col3:
    st.metric("Skewness", f"{skewness_value:,.4f}")

with row2_col4:
    st.metric("Kurtosis", f"{kurtosis_value:,.4f}")

# ============================================================
# INTERACTIVE DISTRIBUTION VISUALIZATION
# ============================================================

import plotly.express as px

st.subheader(f"Distribution Analysis — {selected_variable}")

chart_col1, chart_col2 = st.columns(2)

# ------------------------------------------------------------
# Histogram
# ------------------------------------------------------------

with chart_col1:

    fig_hist = px.histogram(
        x=selected_data,
        nbins=30,
        title=f"Distribution of {selected_variable}"
    )

    fig_hist.update_layout(
        xaxis_title=selected_variable,
        yaxis_title="Frequency",
        bargap=0.05,
        height=450,
        margin=dict(l=40, r=20, t=60, b=40)
    )

    fig_hist.update_traces(
        hovertemplate=(
            f"{selected_variable}: %{{x}}"
            "<br>Frequency: %{y}"
            "<extra></extra>"
        )
    )

    st.plotly_chart(
        fig_hist,
        use_container_width=True
    )


# ------------------------------------------------------------
# Density Curve
# ------------------------------------------------------------

with chart_col2:

    density = gaussian_kde(selected_data)

    x_values = np.linspace(
        selected_data.min(),
        selected_data.max(),
        300
    )

    y_values = density(x_values)

    fig_density = px.line(
        x=x_values,
        y=y_values,
        title=f"Density Distribution of {selected_variable}"
    )

    fig_density.update_layout(
        xaxis_title=selected_variable,
        yaxis_title="Density",
        height=450,
        margin=dict(l=40, r=20, t=60, b=40),
        showlegend=False
    )

    fig_density.update_traces(
        hovertemplate=(
            f"{selected_variable}: %{{x:.4f}}"
            "<br>Density: %{y:.6f}"
            "<extra></extra>"
        )
    )

    st.plotly_chart(
        fig_density,
        use_container_width=True
    )

# ============================================================
# INTERACTIVE STATISTICAL RESULTS TABLE
# ============================================================

st.subheader(f"Statistical Results — {selected_variable}")

statistics_table = pd.DataFrame({
    "Statistic": [
        "Mean",
        "Median",
        "Mode",
        "Variance",
        "Standard Deviation",
        "Range",
        "Skewness",
        "Kurtosis"
    ],
    "Value": [
        mean_value,
        median_value,
        mode_value,
        variance_value,
        std_value,
        range_value,
        skewness_value,
        kurtosis_value
    ]
})

statistics_table["Value"] = statistics_table["Value"].round(6)

st.dataframe(
    statistics_table,
    use_container_width=True,
    hide_index=True
)

# ============================================================
# DATA QUALITY SUMMARY
# ============================================================

st.subheader("Data Quality Summary")

missing_values = int(data[selected_variable].isna().sum())
valid_observations = int(selected_data.count())

missing_percentage = (
    missing_values / len(data) * 100
)

quality_col1, quality_col2, quality_col3 = st.columns(3)

with quality_col1:
    st.metric(
        "Missing Values",
        f"{missing_values:,}"
    )

with quality_col2:
    st.metric(
        "Valid Observations",
        f"{valid_observations:,}"
    )

with quality_col3:
    st.metric(
        "Missing %",
        f"{missing_percentage:.2f}%"
    )


# ============================================================
# METHODOLOGY
# ============================================================

st.divider()

st.subheader("Methodology")

st.markdown(
    """
    **Data Source:** Data set (2).xlsx

    **Analysis:** Descriptive statistical analysis of numeric
    commodity and energy market variables.

    **Measures Calculated:** Mean, Median, Mode, Variance,
    Standard Deviation, Range, Skewness, and Kurtosis.

    **Visualization:** Interactive Plotly histogram and box plot.

    **Technology:** Python, Pandas, Streamlit, Plotly, and OpenPyXL.
    """
)

st.divider()

st.caption(
    "Commodity & Energy Statistical Analyzer | "
    "Interactive EDA Dashboard"
)

