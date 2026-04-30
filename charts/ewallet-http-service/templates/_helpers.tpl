{{- define "ewallet-http-service.fullname" -}}
{{- if contains .Chart.Name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- define "ewallet-http-service.labels" -}}
app.kubernetes.io/name: {{ include "ewallet-http-service.fullname" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
{{- define "ewallet-http-service.selectorLabels" -}}
app.kubernetes.io/name: {{ include "ewallet-http-service.fullname" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
