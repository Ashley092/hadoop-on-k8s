{{/* vim: set filetype=mustache: */}}
{{/*
Expand the name of the chart.
*/}}
{{- define "hadoop.name" -}}
{{- $chartName := "hadoop" -}}
{{- if and $.Chart $.Chart.Name -}}
{{- $chartName = $.Chart.Name -}}
{{- end -}}
{{- $chartName | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "hadoop.fullname" -}}
{{- $chartName := "hadoop" -}}
{{- $releaseName := "release" -}}
{{- if and $.Chart $.Chart.Name -}}
{{- $chartName = $.Chart.Name -}}
{{- end -}}
{{- if and $.Release $.Release.Name -}}
{{- $releaseName = $.Release.Name -}}
{{- end -}}
{{- printf "%s-%s" $releaseName $chartName | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "hadoop.chart" -}}
{{- $chartName := "hadoop" -}}
{{- $chartVersion := "0.1.0" -}}
{{- if and $.Chart $.Chart.Name -}}
{{- $chartName = $.Chart.Name -}}
{{- end -}}
{{- if and $.Chart $.Chart.Version -}}
{{- $chartVersion = $.Chart.Version -}}
{{- end -}}
{{- printf "%s-%s" $chartName $chartVersion | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end -}}