{
  autoscaling: {
    // Transforms each element using the function f.
    mapAdditionalMetrics(f): { autoscaling+: { additionalMetrics: std.map(f, super.additionalMetrics) } },
    withAdditionalMetrics(additionalMetrics): { autoscaling+: { additionalMetrics: if std.isArray(v=additionalMetrics) then additionalMetrics else [additionalMetrics] } },
    // **Note:** This function appends passed data to existing values
    withAdditionalMetricsMixin(additionalMetrics): { autoscaling+: { additionalMetrics+: if std.isArray(v=additionalMetrics) then additionalMetrics else [additionalMetrics] } },
    withBehavior(behavior): { autoscaling+: { behavior: behavior } },
    // **Note:** This function merges passed data with existing values
    withBehaviorMixin(behavior): { autoscaling+: { behavior+: behavior } },
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } },
  },
  clusterRole: {
    clusterRoleBinding: {
      withAnnotations(annotations): { clusterRole+: { clusterRoleBinding+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { clusterRole+: { clusterRoleBinding+: { annotations+: annotations } } },
      withName(name): { clusterRole+: { clusterRoleBinding+: { name: name } } },
    },
    // Transforms each element using the function f.
    mapRules(f): { clusterRole+: { rules: std.map(f, super.rules) } },
    withAnnotations(annotations): { clusterRole+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { clusterRole+: { annotations+: annotations } },
    withClusterRoleBinding(clusterRoleBinding): { clusterRole+: { clusterRoleBinding: clusterRoleBinding } },
    // **Note:** This function merges passed data with existing values
    withClusterRoleBindingMixin(clusterRoleBinding): { clusterRole+: { clusterRoleBinding+: clusterRoleBinding } },
    withCreate(create): { clusterRole+: { create: create } },
    withName(name): { clusterRole+: { name: name } },
    withRules(rules): { clusterRole+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { clusterRole+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  // OpenTelemetry Collector executable
  command: {
    // Transforms each element using the function f.
    mapExtraArgs(f): { command+: { extraArgs: std.map(f, super.extraArgs) } },
    withExtraArgs(extraArgs): { command+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { command+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    withName(name): { command+: { name: name } },
  },
  configMap: {
    // Specifies whether a configMap should be created (true by default).
    withCreate(create): { configMap+: { create: create } },
    // Specifies an existing configMap to be mounted to the pod
    withExistingName(existingName): { configMap+: { existingName: existingName } },
    // Relative path to the template file used to generate a custom configMap. Needed for pod restart on custom config change.
    withExistingPath(existingPath): { configMap+: { existingPath: existingPath } },
    // Named ConfigMap template to checksum when it is defined in a parent chart.
    withExistingTemplate(existingTemplate): { configMap+: { existingTemplate: existingTemplate } },
  },
  // Helpers to construct a single item of `extraContainers`.
  extraContainers: {
    withName(name): { name: name },
  },
  httproute: {
    // Transforms each element using the function f.
    mapHostnames(f): { httproute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httproute+: { parentRefs: std.map(f, super.parentRefs) } },
    // Transforms each element using the function f.
    mapRules(f): { httproute+: { rules: std.map(f, super.rules) } },
    // Helpers to construct a single item of `rules`.
    rules: {
      // Helpers to construct a single item of `backendRefs`.
      backendRefs: {
        withName(name): { name: name },
        withPort(port): { port: port },
        withWeight(weight): { weight: weight },
      },
      // Transforms each element using the function f.
      mapBackendRefs(f): { backendRefs: std.map(f, super.backendRefs) },
      // Transforms the element whose `name` matches using transformFunc.
      mapBackendRefsByName(name, transformFunc): { backendRefs: [if c.name == name then transformFunc(c) else c for c in super.backendRefs] },
      // Transforms each element using the function f.
      mapFilters(f): { filters: std.map(f, super.filters) },
      // Transforms each element using the function f.
      mapMatches(f): { matches: std.map(f, super.matches) },
      withBackendRefs(backendRefs): { backendRefs: if std.isArray(v=backendRefs) then backendRefs else [backendRefs] },
      // **Note:** This function appends passed data to existing values
      withBackendRefsMixin(backendRefs): { backendRefs+: if std.isArray(v=backendRefs) then backendRefs else [backendRefs] },
      withFilters(filters): { filters: if std.isArray(v=filters) then filters else [filters] },
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { filters+: if std.isArray(v=filters) then filters else [filters] },
      withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
    },
    withAnnotations(annotations): { httproute+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { httproute+: { annotations+: annotations } },
    withApiVersion(apiVersion): { httproute+: { apiVersion: apiVersion } },
    withEnabled(enabled): { httproute+: { enabled: enabled } },
    withHostnames(hostnames): { httproute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httproute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    withParentRefs(parentRefs): { httproute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httproute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    withRules(rules): { httproute+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { httproute+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  // Image use in both standalone and agent configs
  image: {
    withDigest(digest): { image+: { digest: digest } },
    // Allowed values: `"IfNotPresent"`, `"Always"`, `"Never"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    withRegistry(registry): { image+: { registry: registry } },
    withRepository(repository): { image+: { repository: repository } },
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Helpers to construct a single item of `additionalIngresses`.
    additionalIngresses: {
      // Helpers to construct a single item of `hosts`.
      hosts: {
        // Transforms each element using the function f.
        mapPaths(f): { paths: std.map(f, super.paths) },
        // Helpers to construct a single item of `paths`.
        paths: {
          withPath(path): { path: path },
          // Allowed values: `"Exact"`, `"Prefix"`, `"ImplementationSpecific"`
          withPathType(pathType): { pathType: pathType },
          withPort(port): { port: port },
        },
        withHost(host): { host: host },
        withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
        // **Note:** This function appends passed data to existing values
        withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
      },
      // Transforms each element using the function f.
      mapHosts(f): { hosts: std.map(f, super.hosts) },
      // Transforms each element using the function f.
      mapTls(f): { tls: std.map(f, super.tls) },
      // Helpers to construct a single item of `tls`.
      tls: {
        // Transforms each element using the function f.
        mapHosts(f): { hosts: std.map(f, super.hosts) },
        withHosts(hosts): { hosts: if std.isArray(v=hosts) then hosts else [hosts] },
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { hosts+: if std.isArray(v=hosts) then hosts else [hosts] },
        withSecretName(secretName): { secretName: secretName },
      },
      withAnnotations(annotations): { annotations: annotations },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { annotations+: annotations },
      withHosts(hosts): { hosts: if std.isArray(v=hosts) then hosts else [hosts] },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { hosts+: if std.isArray(v=hosts) then hosts else [hosts] },
      withIngressClassName(ingressClassName): { ingressClassName: ingressClassName },
      withName(name): { name: name },
      withTls(tls): { tls: if std.isArray(v=tls) then tls else [tls] },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { tls+: if std.isArray(v=tls) then tls else [tls] },
    },
    // Helpers to construct a single item of `hosts`.
    hosts: {
      // Transforms each element using the function f.
      mapPaths(f): { paths: std.map(f, super.paths) },
      // Helpers to construct a single item of `paths`.
      paths: {
        withPath(path): { path: path },
        // Allowed values: `"Exact"`, `"Prefix"`, `"ImplementationSpecific"`
        withPathType(pathType): { pathType: pathType },
        withPort(port): { port: port },
      },
      withHost(host): { host: host },
      withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
    },
    // Transforms each element using the function f.
    mapAdditionalIngresses(f): { ingress+: { additionalIngresses: std.map(f, super.additionalIngresses) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapAdditionalIngressesByName(name, transformFunc): { ingress+: { additionalIngresses: [if c.name == name then transformFunc(c) else c for c in super.additionalIngresses] } },
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    // Transforms each element using the function f.
    mapTls(f): { ingress+: { tls: std.map(f, super.tls) } },
    // Helpers to construct a single item of `tls`.
    tls: {
      // Transforms each element using the function f.
      mapHosts(f): { hosts: std.map(f, super.hosts) },
      withHosts(hosts): { hosts: if std.isArray(v=hosts) then hosts else [hosts] },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { hosts+: if std.isArray(v=hosts) then hosts else [hosts] },
      withSecretName(secretName): { secretName: secretName },
    },
    withAdditionalIngresses(additionalIngresses): { ingress+: { additionalIngresses: if std.isArray(v=additionalIngresses) then additionalIngresses else [additionalIngresses] } },
    // **Note:** This function appends passed data to existing values
    withAdditionalIngressesMixin(additionalIngresses): { ingress+: { additionalIngresses+: if std.isArray(v=additionalIngresses) then additionalIngresses else [additionalIngresses] } },
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    withIngressClassName(ingressClassName): { ingress+: { ingressClassName: ingressClassName } },
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  // Helpers to construct a single item of `initContainers`.
  initContainers: {
    withName(name): { name: name },
  },
  internalTelemetryViaOTLP: {
    // Helpers to construct a single item of `headers`.
    headers: {
      withName(name): { name: name },
    },
    logs: {
      // Helpers to construct a single item of `headers`.
      headers: {
        withName(name): { name: name },
      },
      // Transforms each element using the function f.
      mapHeaders(f): { internalTelemetryViaOTLP+: { logs+: { headers: std.map(f, super.headers) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapHeadersByName(name, transformFunc): { internalTelemetryViaOTLP+: { logs+: { headers: [if c.name == name then transformFunc(c) else c for c in super.headers] } } },
      withEnabled(enabled): { internalTelemetryViaOTLP+: { logs+: { enabled: enabled } } },
      withEndpoint(endpoint): { internalTelemetryViaOTLP+: { logs+: { endpoint: endpoint } } },
      withHeaders(headers): { internalTelemetryViaOTLP+: { logs+: { headers: if std.isArray(v=headers) then headers else [headers] } } },
      // **Note:** This function appends passed data to existing values
      withHeadersMixin(headers): { internalTelemetryViaOTLP+: { logs+: { headers+: if std.isArray(v=headers) then headers else [headers] } } },
    },
    // Transforms each element using the function f.
    mapHeaders(f): { internalTelemetryViaOTLP+: { headers: std.map(f, super.headers) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapHeadersByName(name, transformFunc): { internalTelemetryViaOTLP+: { headers: [if c.name == name then transformFunc(c) else c for c in super.headers] } },
    metrics: {
      // Helpers to construct a single item of `headers`.
      headers: {
        withName(name): { name: name },
      },
      // Transforms each element using the function f.
      mapHeaders(f): { internalTelemetryViaOTLP+: { metrics+: { headers: std.map(f, super.headers) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapHeadersByName(name, transformFunc): { internalTelemetryViaOTLP+: { metrics+: { headers: [if c.name == name then transformFunc(c) else c for c in super.headers] } } },
      withEnabled(enabled): { internalTelemetryViaOTLP+: { metrics+: { enabled: enabled } } },
      withEndpoint(endpoint): { internalTelemetryViaOTLP+: { metrics+: { endpoint: endpoint } } },
      withHeaders(headers): { internalTelemetryViaOTLP+: { metrics+: { headers: if std.isArray(v=headers) then headers else [headers] } } },
      // **Note:** This function appends passed data to existing values
      withHeadersMixin(headers): { internalTelemetryViaOTLP+: { metrics+: { headers+: if std.isArray(v=headers) then headers else [headers] } } },
    },
    traces: {
      // Helpers to construct a single item of `headers`.
      headers: {
        withName(name): { name: name },
      },
      // Transforms each element using the function f.
      mapHeaders(f): { internalTelemetryViaOTLP+: { traces+: { headers: std.map(f, super.headers) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapHeadersByName(name, transformFunc): { internalTelemetryViaOTLP+: { traces+: { headers: [if c.name == name then transformFunc(c) else c for c in super.headers] } } },
      withEnabled(enabled): { internalTelemetryViaOTLP+: { traces+: { enabled: enabled } } },
      withEndpoint(endpoint): { internalTelemetryViaOTLP+: { traces+: { endpoint: endpoint } } },
      withHeaders(headers): { internalTelemetryViaOTLP+: { traces+: { headers: if std.isArray(v=headers) then headers else [headers] } } },
      // **Note:** This function appends passed data to existing values
      withHeadersMixin(headers): { internalTelemetryViaOTLP+: { traces+: { headers+: if std.isArray(v=headers) then headers else [headers] } } },
    },
    withEndpoint(endpoint): { internalTelemetryViaOTLP+: { endpoint: endpoint } },
    withHeaders(headers): { internalTelemetryViaOTLP+: { headers: if std.isArray(v=headers) then headers else [headers] } },
    // **Note:** This function appends passed data to existing values
    withHeadersMixin(headers): { internalTelemetryViaOTLP+: { headers+: if std.isArray(v=headers) then headers else [headers] } },
    withLogs(logs): { internalTelemetryViaOTLP+: { logs: logs } },
    // **Note:** This function merges passed data with existing values
    withLogsMixin(logs): { internalTelemetryViaOTLP+: { logs+: logs } },
    withMetrics(metrics): { internalTelemetryViaOTLP+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { internalTelemetryViaOTLP+: { metrics+: metrics } },
    withTraces(traces): { internalTelemetryViaOTLP+: { traces: traces } },
    // **Note:** This function merges passed data with existing values
    withTracesMixin(traces): { internalTelemetryViaOTLP+: { traces+: traces } },
  },
  lifecycleHooks: {
    postStart: {
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { lifecycleHooks+: { postStart+: { exec+: { command: std.map(f, super.command) } } } },
        withCommand(command): { lifecycleHooks+: { postStart+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { lifecycleHooks+: { postStart+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      httpGet: {
        // Transforms each element using the function f.
        mapHttpHeaders(f): { lifecycleHooks+: { postStart+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } },
        withHost(host): { lifecycleHooks+: { postStart+: { httpGet+: { host: host } } } },
        withHttpHeaders(httpHeaders): { lifecycleHooks+: { postStart+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        // **Note:** This function appends passed data to existing values
        withHttpHeadersMixin(httpHeaders): { lifecycleHooks+: { postStart+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        withPath(path): { lifecycleHooks+: { postStart+: { httpGet+: { path: path } } } },
        withPort(port): { lifecycleHooks+: { postStart+: { httpGet+: { port: port } } } },
        withScheme(scheme): { lifecycleHooks+: { postStart+: { httpGet+: { scheme: scheme } } } },
      },
      withExec(exec): { lifecycleHooks+: { postStart+: { exec: exec } } },
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { lifecycleHooks+: { postStart+: { exec+: exec } } },
      withHttpGet(httpGet): { lifecycleHooks+: { postStart+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { lifecycleHooks+: { postStart+: { httpGet+: httpGet } } },
    },
    preStop: {
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { lifecycleHooks+: { preStop+: { exec+: { command: std.map(f, super.command) } } } },
        withCommand(command): { lifecycleHooks+: { preStop+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { lifecycleHooks+: { preStop+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      httpGet: {
        // Transforms each element using the function f.
        mapHttpHeaders(f): { lifecycleHooks+: { preStop+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } },
        withHost(host): { lifecycleHooks+: { preStop+: { httpGet+: { host: host } } } },
        withHttpHeaders(httpHeaders): { lifecycleHooks+: { preStop+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        // **Note:** This function appends passed data to existing values
        withHttpHeadersMixin(httpHeaders): { lifecycleHooks+: { preStop+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } },
        withPath(path): { lifecycleHooks+: { preStop+: { httpGet+: { path: path } } } },
        withPort(port): { lifecycleHooks+: { preStop+: { httpGet+: { port: port } } } },
        withScheme(scheme): { lifecycleHooks+: { preStop+: { httpGet+: { scheme: scheme } } } },
      },
      sleep: {
        withSeconds(seconds): { lifecycleHooks+: { preStop+: { sleep+: { seconds: seconds } } } },
      },
      withExec(exec): { lifecycleHooks+: { preStop+: { exec: exec } } },
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { lifecycleHooks+: { preStop+: { exec+: exec } } },
      withHttpGet(httpGet): { lifecycleHooks+: { preStop+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { lifecycleHooks+: { preStop+: { httpGet+: httpGet } } },
      withSleep(sleep): { lifecycleHooks+: { preStop+: { sleep: sleep } } },
      // **Note:** This function merges passed data with existing values
      withSleepMixin(sleep): { lifecycleHooks+: { preStop+: { sleep+: sleep } } },
    },
    withPostStart(postStart): { lifecycleHooks+: { postStart: postStart } },
    // **Note:** This function merges passed data with existing values
    withPostStartMixin(postStart): { lifecycleHooks+: { postStart+: postStart } },
    withPreStop(preStop): { lifecycleHooks+: { preStop: preStop } },
    // **Note:** This function merges passed data with existing values
    withPreStopMixin(preStop): { lifecycleHooks+: { preStop+: preStop } },
  },
  livenessProbe: {
    httpGet: {
      withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
      withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
    },
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { livenessProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms the element whose `name` matches using transformFunc.
  mapExtraContainersByName(name, transformFunc): { extraContainers: [if c.name == name then transformFunc(c) else c for c in super.extraContainers] },
  // Transforms each element using the function f.
  mapExtraEnvs(f): { extraEnvs: std.map(f, super.extraEnvs) },
  // Transforms each element using the function f.
  mapExtraEnvsFrom(f): { extraEnvsFrom: std.map(f, super.extraEnvsFrom) },
  // Transforms each element using the function f.
  mapExtraManifests(f): { extraManifests: std.map(f, super.extraManifests) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms the element whose `name` matches using transformFunc.
  mapInitContainersByName(name, transformFunc): { initContainers: [if c.name == name then transformFunc(c) else c for c in super.initContainers] },
  // Transforms each element using the function f.
  mapResizePolicy(f): { resizePolicy: std.map(f, super.resizePolicy) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  networkPolicy: {
    // Transforms each element using the function f.
    mapAllowIngressFrom(f): { networkPolicy+: { allowIngressFrom: std.map(f, super.allowIngressFrom) } },
    // Transforms each element using the function f.
    mapEgressRules(f): { networkPolicy+: { egressRules: std.map(f, super.egressRules) } },
    // Transforms each element using the function f.
    mapExtraIngressRules(f): { networkPolicy+: { extraIngressRules: std.map(f, super.extraIngressRules) } },
    // List of sources which should be able to access the collector. See the standard NetworkPolicy 'spec.ingress.from' definition for more information: https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/network-policy-v1/. If left empty, ingress traffic will be permitted on to all enabled ports from all sources.
    withAllowIngressFrom(allowIngressFrom): { networkPolicy+: { allowIngressFrom: if std.isArray(v=allowIngressFrom) then allowIngressFrom else [allowIngressFrom] } },
    // List of sources which should be able to access the collector. See the standard NetworkPolicy 'spec.ingress.from' definition for more information: https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/network-policy-v1/. If left empty, ingress traffic will be permitted on to all enabled ports from all sources.
    //
    // **Note:** This function appends passed data to existing values
    withAllowIngressFromMixin(allowIngressFrom): { networkPolicy+: { allowIngressFrom+: if std.isArray(v=allowIngressFrom) then allowIngressFrom else [allowIngressFrom] } },
    withAnnotations(annotations): { networkPolicy+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { networkPolicy+: { annotations+: annotations } },
    // Optional egress configuration, see the standard NetworkPolicy 'spec.egress' definition for more information: https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/network-policy-v1/
    withEgressRules(egressRules): { networkPolicy+: { egressRules: if std.isArray(v=egressRules) then egressRules else [egressRules] } },
    // Optional egress configuration, see the standard NetworkPolicy 'spec.egress' definition for more information: https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/network-policy-v1/
    //
    // **Note:** This function appends passed data to existing values
    withEgressRulesMixin(egressRules): { networkPolicy+: { egressRules+: if std.isArray(v=egressRules) then egressRules else [egressRules] } },
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // Additional ingress rules to apply to the policy. See the standard NetworkPolicy 'spec.ingress' definition for more information: https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/network-policy-v1/
    withExtraIngressRules(extraIngressRules): { networkPolicy+: { extraIngressRules: if std.isArray(v=extraIngressRules) then extraIngressRules else [extraIngressRules] } },
    // Additional ingress rules to apply to the policy. See the standard NetworkPolicy 'spec.ingress' definition for more information: https://kubernetes.io/docs/reference/kubernetes-api/policy-resources/network-policy-v1/
    //
    // **Note:** This function appends passed data to existing values
    withExtraIngressRulesMixin(extraIngressRules): { networkPolicy+: { extraIngressRules+: if std.isArray(v=extraIngressRules) then extraIngressRules else [extraIngressRules] } },
  },
  podDisruptionBudget: {
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
  },
  podMonitor: {
    // Transforms each element using the function f.
    mapMetricsEndpoints(f): { podMonitor+: { metricsEndpoints: std.map(f, super.metricsEndpoints) } },
    withEnabled(enabled): { podMonitor+: { enabled: enabled } },
    withExtraLabels(extraLabels): { podMonitor+: { extraLabels: extraLabels } },
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { podMonitor+: { extraLabels+: extraLabels } },
    withMetricsEndpoints(metricsEndpoints): { podMonitor+: { metricsEndpoints: if std.isArray(v=metricsEndpoints) then metricsEndpoints else [metricsEndpoints] } },
    // **Note:** This function appends passed data to existing values
    withMetricsEndpointsMixin(metricsEndpoints): { podMonitor+: { metricsEndpoints+: if std.isArray(v=metricsEndpoints) then metricsEndpoints else [metricsEndpoints] } },
  },
  presets: {
    annotationDiscovery: {
      withLogs(logs): { presets+: { annotationDiscovery+: { logs: logs } } },
      withMetrics(metrics): { presets+: { annotationDiscovery+: { metrics: metrics } } },
    },
    clusterMetrics: {
      // Specifies whether the collector should use leader election extension to collect cluster metrics.
      withDisableLeaderElection(disableLeaderElection): { presets+: { clusterMetrics+: { disableLeaderElection: disableLeaderElection } } },
      // Specifies whether the collector should collect cluster metrics.
      withEnabled(enabled): { presets+: { clusterMetrics+: { enabled: enabled } } },
    },
    hostMetrics: {
      // Specifies whether the collector should collect host metrics.
      withEnabled(enabled): { presets+: { hostMetrics+: { enabled: enabled } } },
      // Reduces Linux host filesystem access for the hostMetrics preset and disables the filesystem scraper by default.
      withHardenedMode(hardenedMode): { presets+: { hostMetrics+: { hardenedMode: hardenedMode } } },
    },
    kubeletMetrics: {
      // Specifies whether the collector should collect kubelet metrics.
      withEnabled(enabled): { presets+: { kubeletMetrics+: { enabled: enabled } } },
    },
    kubernetesAttributes: {
      // Specifies whether the collector should add Kubernetes metdata to resource attributes.
      withEnabled(enabled): { presets+: { kubernetesAttributes+: { enabled: enabled } } },
      // Specifies whether the k8s_attributes processor should extract all pod annotations.
      withExtractAllPodAnnotations(extractAllPodAnnotations): { presets+: { kubernetesAttributes+: { extractAllPodAnnotations: extractAllPodAnnotations } } },
      // Specifies whether the k8s_attributes processor should extract all pod labels.
      withExtractAllPodLabels(extractAllPodLabels): { presets+: { kubernetesAttributes+: { extractAllPodLabels: extractAllPodLabels } } },
    },
    kubernetesEvents: {
      // Specifies whether the collector should collect Kubernetes events.
      withEnabled(enabled): { presets+: { kubernetesEvents+: { enabled: enabled } } },
      // Specifies whether the preset should use the k8s_events receiver instead of the k8sobjects receiver.
      withUseK8sEventsReceiver(useK8sEventsReceiver): { presets+: { kubernetesEvents+: { useK8sEventsReceiver: useK8sEventsReceiver } } },
    },
    kubernetesObjects: {
      apiExtensions: {
        // Specifies whether API extensions resources (customresourcedefinitions) should be collected.
        withEnabled(enabled): { presets+: { kubernetesObjects+: { apiExtensions+: { enabled: enabled } } } },
      },
      autoscaling: {
        vpa: {
          // Specifies whether verticalpodautoscalers should be collected. Requires VPA CRD to be installed.
          withEnabled(enabled): { presets+: { kubernetesObjects+: { autoscaling+: { vpa+: { enabled: enabled } } } } },
        },
        // Specifies whether autoscaling resources (horizontalpodautoscalers) should be collected.
        withEnabled(enabled): { presets+: { kubernetesObjects+: { autoscaling+: { enabled: enabled } } } },
        withVpa(vpa): { presets+: { kubernetesObjects+: { autoscaling+: { vpa: vpa } } } },
        // **Note:** This function merges passed data with existing values
        withVpaMixin(vpa): { presets+: { kubernetesObjects+: { autoscaling+: { vpa+: vpa } } } },
      },
      core: {
        // Specifies whether core resources (pods, nodes, namespaces, services, serviceaccounts, deployments, replicasets, daemonsets, statefulsets, jobs, cronjobs) should be collected.
        withEnabled(enabled): { presets+: { kubernetesObjects+: { core+: { enabled: enabled } } } },
      },
      events: {
        // Specifies whether Kubernetes events should be collected in watch mode.
        withEnabled(enabled): { presets+: { kubernetesObjects+: { events+: { enabled: enabled } } } },
      },
      networking: {
        // Specifies whether networking resources (ingresses, networkpolicies) should be collected.
        withEnabled(enabled): { presets+: { kubernetesObjects+: { networking+: { enabled: enabled } } } },
      },
      policy: {
        // Specifies whether policy resources (poddisruptionbudgets) should be collected.
        withEnabled(enabled): { presets+: { kubernetesObjects+: { policy+: { enabled: enabled } } } },
      },
      rbac: {
        // Specifies whether RBAC resources (roles, rolebindings, clusterroles, clusterrolebindings) should be collected.
        withEnabled(enabled): { presets+: { kubernetesObjects+: { rbac+: { enabled: enabled } } } },
      },
      storage: {
        // Specifies whether storage resources (storageclasses, persistentvolumes, persistentvolumeclaims) should be collected.
        withEnabled(enabled): { presets+: { kubernetesObjects+: { storage+: { enabled: enabled } } } },
      },
      withApiExtensions(apiExtensions): { presets+: { kubernetesObjects+: { apiExtensions: apiExtensions } } },
      // **Note:** This function merges passed data with existing values
      withApiExtensionsMixin(apiExtensions): { presets+: { kubernetesObjects+: { apiExtensions+: apiExtensions } } },
      withAutoscaling(autoscaling): { presets+: { kubernetesObjects+: { autoscaling: autoscaling } } },
      // **Note:** This function merges passed data with existing values
      withAutoscalingMixin(autoscaling): { presets+: { kubernetesObjects+: { autoscaling+: autoscaling } } },
      withCore(core): { presets+: { kubernetesObjects+: { core: core } } },
      // **Note:** This function merges passed data with existing values
      withCoreMixin(core): { presets+: { kubernetesObjects+: { core+: core } } },
      // Specifies whether the collector should use leader election extension to collect Kubernetes objects when in daemonset mode.
      withDisableLeaderElection(disableLeaderElection): { presets+: { kubernetesObjects+: { disableLeaderElection: disableLeaderElection } } },
      // Specifies whether the collector should collect Kubernetes objects via the k8sobjects receiver.
      withEnabled(enabled): { presets+: { kubernetesObjects+: { enabled: enabled } } },
      withEvents(events): { presets+: { kubernetesObjects+: { events: events } } },
      // **Note:** This function merges passed data with existing values
      withEventsMixin(events): { presets+: { kubernetesObjects+: { events+: events } } },
      withNetworking(networking): { presets+: { kubernetesObjects+: { networking: networking } } },
      // **Note:** This function merges passed data with existing values
      withNetworkingMixin(networking): { presets+: { kubernetesObjects+: { networking+: networking } } },
      withPolicy(policy): { presets+: { kubernetesObjects+: { policy: policy } } },
      // **Note:** This function merges passed data with existing values
      withPolicyMixin(policy): { presets+: { kubernetesObjects+: { policy+: policy } } },
      withRbac(rbac): { presets+: { kubernetesObjects+: { rbac: rbac } } },
      // **Note:** This function merges passed data with existing values
      withRbacMixin(rbac): { presets+: { kubernetesObjects+: { rbac+: rbac } } },
      withStorage(storage): { presets+: { kubernetesObjects+: { storage: storage } } },
      // **Note:** This function merges passed data with existing values
      withStorageMixin(storage): { presets+: { kubernetesObjects+: { storage+: storage } } },
      // Specifies whether the collector should also collect Kubernetes objects in watch mode. When false (default), only pull mode is used.
      withWatch(watch): { presets+: { kubernetesObjects+: { watch: watch } } },
    },
    logsCollection: {
      // Specifies whether the collector should collect logs.
      withEnabled(enabled): { presets+: { logsCollection+: { enabled: enabled } } },
      // Specifies whether the collector should collect its own logs.
      withIncludeCollectorLogs(includeCollectorLogs): { presets+: { logsCollection+: { includeCollectorLogs: includeCollectorLogs } } },
      // Specifies the max recombine log size.
      withMaxRecombineLogSize(maxRecombineLogSize): { presets+: { logsCollection+: { maxRecombineLogSize: maxRecombineLogSize } } },
      // Specifies whether logs checkpoints should be stored in /var/lib/otelcol/ host directory.
      withStoreCheckpoints(storeCheckpoints): { presets+: { logsCollection+: { storeCheckpoints: storeCheckpoints } } },
    },
    profiling: {
      // Specifies whether the collector should collect profiling data.
      withEnabled(enabled): { presets+: { profiling+: { enabled: enabled } } },
    },
    resourceDetection: {
      aks: {
        // Specifies whether the AKS resource detector should be enabled.
        withEnabled(enabled): { presets+: { resourceDetection+: { aks+: { enabled: enabled } } } },
      },
      eks: {
        // Specifies whether the EKS resource detector should be enabled.
        withEnabled(enabled): { presets+: { resourceDetection+: { eks+: { enabled: enabled } } } },
      },
      env: {
        // Specifies whether the env resource detector should be enabled.
        withEnabled(enabled): { presets+: { resourceDetection+: { env+: { enabled: enabled } } } },
      },
      gcp: {
        // Specifies whether the GCP resource detector should be enabled.
        withEnabled(enabled): { presets+: { resourceDetection+: { gcp+: { enabled: enabled } } } },
      },
      k8sApi: {
        // Specifies whether the k8s_api resource detector should be enabled.
        withEnabled(enabled): { presets+: { resourceDetection+: { k8s_api+: { enabled: enabled } } } },
      },
      k8snode: {
        // Deprecated: use k8s_api instead. Specifies whether the k8snode resource detector should be enabled.
        withEnabled(enabled): { presets+: { resourceDetection+: { k8snode+: { enabled: enabled } } } },
      },
      withAks(aks): { presets+: { resourceDetection+: { aks: aks } } },
      // **Note:** This function merges passed data with existing values
      withAksMixin(aks): { presets+: { resourceDetection+: { aks+: aks } } },
      withEks(eks): { presets+: { resourceDetection+: { eks: eks } } },
      // **Note:** This function merges passed data with existing values
      withEksMixin(eks): { presets+: { resourceDetection+: { eks+: eks } } },
      // Specifies whether the resourceDetection preset is enabled. When false, no resourcedetection/env processor is added regardless of individual detector settings.
      withEnabled(enabled): { presets+: { resourceDetection+: { enabled: enabled } } },
      withEnv(env): { presets+: { resourceDetection+: { env: env } } },
      // **Note:** This function merges passed data with existing values
      withEnvMixin(env): { presets+: { resourceDetection+: { env+: env } } },
      withGcp(gcp): { presets+: { resourceDetection+: { gcp: gcp } } },
      // **Note:** This function merges passed data with existing values
      withGcpMixin(gcp): { presets+: { resourceDetection+: { gcp+: gcp } } },
      withK8sApi(k8sApi): { presets+: { resourceDetection+: { k8s_api: k8sApi } } },
      // **Note:** This function merges passed data with existing values
      withK8sApiMixin(k8sApi): { presets+: { resourceDetection+: { k8s_api+: k8sApi } } },
      withK8snode(k8snode): { presets+: { resourceDetection+: { k8snode: k8snode } } },
      // **Note:** This function merges passed data with existing values
      withK8snodeMixin(k8snode): { presets+: { resourceDetection+: { k8snode+: k8snode } } },
    },
    withAnnotationDiscovery(annotationDiscovery): { presets+: { annotationDiscovery: annotationDiscovery } },
    // **Note:** This function merges passed data with existing values
    withAnnotationDiscoveryMixin(annotationDiscovery): { presets+: { annotationDiscovery+: annotationDiscovery } },
    withClusterMetrics(clusterMetrics): { presets+: { clusterMetrics: clusterMetrics } },
    // **Note:** This function merges passed data with existing values
    withClusterMetricsMixin(clusterMetrics): { presets+: { clusterMetrics+: clusterMetrics } },
    withHostMetrics(hostMetrics): { presets+: { hostMetrics: hostMetrics } },
    // **Note:** This function merges passed data with existing values
    withHostMetricsMixin(hostMetrics): { presets+: { hostMetrics+: hostMetrics } },
    withKubeletMetrics(kubeletMetrics): { presets+: { kubeletMetrics: kubeletMetrics } },
    // **Note:** This function merges passed data with existing values
    withKubeletMetricsMixin(kubeletMetrics): { presets+: { kubeletMetrics+: kubeletMetrics } },
    withKubernetesAttributes(kubernetesAttributes): { presets+: { kubernetesAttributes: kubernetesAttributes } },
    // **Note:** This function merges passed data with existing values
    withKubernetesAttributesMixin(kubernetesAttributes): { presets+: { kubernetesAttributes+: kubernetesAttributes } },
    withKubernetesEvents(kubernetesEvents): { presets+: { kubernetesEvents: kubernetesEvents } },
    // **Note:** This function merges passed data with existing values
    withKubernetesEventsMixin(kubernetesEvents): { presets+: { kubernetesEvents+: kubernetesEvents } },
    withKubernetesObjects(kubernetesObjects): { presets+: { kubernetesObjects: kubernetesObjects } },
    // **Note:** This function merges passed data with existing values
    withKubernetesObjectsMixin(kubernetesObjects): { presets+: { kubernetesObjects+: kubernetesObjects } },
    withLogsCollection(logsCollection): { presets+: { logsCollection: logsCollection } },
    // **Note:** This function merges passed data with existing values
    withLogsCollectionMixin(logsCollection): { presets+: { logsCollection+: logsCollection } },
    withProfiling(profiling): { presets+: { profiling: profiling } },
    // **Note:** This function merges passed data with existing values
    withProfilingMixin(profiling): { presets+: { profiling+: profiling } },
    withResourceDetection(resourceDetection): { presets+: { resourceDetection: resourceDetection } },
    // **Note:** This function merges passed data with existing values
    withResourceDetectionMixin(resourceDetection): { presets+: { resourceDetection+: resourceDetection } },
  },
  prometheusRule: {
    defaultRules: {
      // Default: `{}`
      withAdditionalRuleAnnotations(additionalRuleAnnotations): { prometheusRule+: { defaultRules+: { additionalRuleAnnotations: additionalRuleAnnotations } } },
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalRuleAnnotationsMixin(additionalRuleAnnotations): { prometheusRule+: { defaultRules+: { additionalRuleAnnotations+: additionalRuleAnnotations } } },
      // Default: `{}`
      withAdditionalRuleLabels(additionalRuleLabels): { prometheusRule+: { defaultRules+: { additionalRuleLabels: additionalRuleLabels } } },
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalRuleLabelsMixin(additionalRuleLabels): { prometheusRule+: { defaultRules+: { additionalRuleLabels+: additionalRuleLabels } } },
      // Default: `false`
      withEnabled(enabled): { prometheusRule+: { defaultRules+: { enabled: enabled } } },
    },
    // Transforms each element using the function f.
    mapGroups(f): { prometheusRule+: { groups: std.map(f, super.groups) } },
    withDefaultRules(defaultRules): { prometheusRule+: { defaultRules: defaultRules } },
    // **Note:** This function merges passed data with existing values
    withDefaultRulesMixin(defaultRules): { prometheusRule+: { defaultRules+: defaultRules } },
    withEnabled(enabled): { prometheusRule+: { enabled: enabled } },
    withExtraLabels(extraLabels): { prometheusRule+: { extraLabels: extraLabels } },
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { prometheusRule+: { extraLabels+: extraLabels } },
    withGroups(groups): { prometheusRule+: { groups: if std.isArray(v=groups) then groups else [groups] } },
    // **Note:** This function appends passed data to existing values
    withGroupsMixin(groups): { prometheusRule+: { groups+: if std.isArray(v=groups) then groups else [groups] } },
  },
  readinessProbe: {
    httpGet: {
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
    },
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Helpers to construct a single item of `resizePolicy`.
  resizePolicy: {
    withResourceName(resourceName): { resourceName: resourceName },
    // Allowed values: `"NotRequired"`, `"RestartContainer"`
    withRestartPolicy(restartPolicy): { restartPolicy: restartPolicy },
  },
  resources: {
    limits: {
      withCpu(cpu): { resources+: { limits+: { cpu: cpu } } },
      withEphemeralStorage(ephemeralStorage): { resources+: { limits+: { 'ephemeral-storage': ephemeralStorage } } },
      withMemory(memory): { resources+: { limits+: { memory: memory } } },
    },
    requests: {
      withCpu(cpu): { resources+: { requests+: { cpu: cpu } } },
      withEphemeralStorage(ephemeralStorage): { resources+: { requests+: { 'ephemeral-storage': ephemeralStorage } } },
      withMemory(memory): { resources+: { requests+: { memory: memory } } },
    },
    withLimits(limits): { resources+: { limits: limits } },
    // **Note:** This function merges passed data with existing values
    withLimitsMixin(limits): { resources+: { limits+: limits } },
    withRequests(requests): { resources+: { requests: requests } },
    // **Note:** This function merges passed data with existing values
    withRequestsMixin(requests): { resources+: { requests+: requests } },
  },
  rollout: {
    rollingUpdate: {
      withMaxSurge(maxSurge): { rollout+: { rollingUpdate+: { maxSurge: maxSurge } } },
      withMaxUnavailable(maxUnavailable): { rollout+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } },
    },
    withRollingUpdate(rollingUpdate): { rollout+: { rollingUpdate: rollingUpdate } },
    // **Note:** This function merges passed data with existing values
    withRollingUpdateMixin(rollingUpdate): { rollout+: { rollingUpdate+: rollingUpdate } },
    // Allowed values: `"OnDelete"`, `"Recreate"`, `"RollingUpdate"`
    //
    // Default: `"RollingUpdate"`
    withStrategy(strategy): { rollout+: { strategy: strategy } },
  },
  service: {
    // Transforms each element using the function f.
    mapIpFamilies(f): { service+: { ipFamilies: std.map(f, super.ipFamilies) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    withEnabled(enabled): { service+: { enabled: enabled } },
    // Allowed values: `"Cluster"`, `"Local"`, `""`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Allowed values: `"Cluster"`, `"Local"`, `""`
    withInternalTrafficPolicy(internalTrafficPolicy): { service+: { internalTrafficPolicy: internalTrafficPolicy } },
    withIpFamilies(ipFamilies): { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // Allowed values: `"SingleStack"`, `"PreferDualStack"`, `"RequireDualStack"`
    withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipFamilyPolicy: ipFamilyPolicy } },
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Allowed values: `"PreferClose"`, `"PreferSameZone"`, `"PreferSameNode"`
    withTrafficDistribution(trafficDistribution): { service+: { trafficDistribution: trafficDistribution } },
    // Allowed values: `"ClusterIP"`, `"NodePort"`, `"LoadBalancer"`, `"ExternalName"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    withCreate(create): { serviceAccount+: { create: create } },
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceMonitor: {
    // Transforms each element using the function f.
    mapMetricRelabelings(f): { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } },
    // Transforms each element using the function f.
    mapMetricsEndpoints(f): { serviceMonitor+: { metricsEndpoints: std.map(f, super.metricsEndpoints) } },
    // Transforms each element using the function f.
    mapRelabelings(f): { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } },
    // Transforms each element using the function f.
    mapScrapeProtocols(f): { serviceMonitor+: { scrapeProtocols: std.map(f, super.scrapeProtocols) } },
    withConvertClassicHistogramsToNHCB(convertClassicHistogramsToNHCB): { serviceMonitor+: { convertClassicHistogramsToNHCB: convertClassicHistogramsToNHCB } },
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    withExtraLabels(extraLabels): { serviceMonitor+: { extraLabels: extraLabels } },
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { serviceMonitor+: { extraLabels+: extraLabels } },
    // The metricRelabelings Schema
    //
    // Default: `[]`
    withMetricRelabelings(metricRelabelings): { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // The metricRelabelings Schema
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withMetricRelabelingsMixin(metricRelabelings): { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    withMetricsEndpoints(metricsEndpoints): { serviceMonitor+: { metricsEndpoints: if std.isArray(v=metricsEndpoints) then metricsEndpoints else [metricsEndpoints] } },
    // **Note:** This function appends passed data to existing values
    withMetricsEndpointsMixin(metricsEndpoints): { serviceMonitor+: { metricsEndpoints+: if std.isArray(v=metricsEndpoints) then metricsEndpoints else [metricsEndpoints] } },
    // The relabelings Schema
    //
    // Default: `[]`
    withRelabelings(relabelings): { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // The relabelings Schema
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withRelabelingsMixin(relabelings): { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    withScrapeClassicHistograms(scrapeClassicHistograms): { serviceMonitor+: { scrapeClassicHistograms: scrapeClassicHistograms } },
    withScrapeNativeHistograms(scrapeNativeHistograms): { serviceMonitor+: { scrapeNativeHistograms: scrapeNativeHistograms } },
    withScrapeProtocols(scrapeProtocols): { serviceMonitor+: { scrapeProtocols: if std.isArray(v=scrapeProtocols) then scrapeProtocols else [scrapeProtocols] } },
    // **Note:** This function appends passed data to existing values
    withScrapeProtocolsMixin(scrapeProtocols): { serviceMonitor+: { scrapeProtocols+: if std.isArray(v=scrapeProtocols) then scrapeProtocols else [scrapeProtocols] } },
  },
  startupProbe: {
    httpGet: {
      withPath(path): { startupProbe+: { httpGet+: { path: path } } },
      withPort(port): { startupProbe+: { httpGet+: { port: port } } },
    },
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { startupProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { startupProbe+: { httpGet+: httpGet } },
    withInitialDelaySeconds(initialDelaySeconds): { startupProbe+: { initialDelaySeconds: initialDelaySeconds } },
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { startupProbe+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTimeoutSeconds(timeoutSeconds): { startupProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  statefulset: {
    // Transforms each element using the function f.
    mapVolumeClaimTemplates(f): { statefulset+: { volumeClaimTemplates: std.map(f, super.volumeClaimTemplates) } },
    withPodManagementPolicy(podManagementPolicy): { statefulset+: { podManagementPolicy: podManagementPolicy } },
    withVolumeClaimTemplates(volumeClaimTemplates): { statefulset+: { volumeClaimTemplates: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
    // **Note:** This function appends passed data to existing values
    withVolumeClaimTemplatesMixin(volumeClaimTemplates): { statefulset+: { volumeClaimTemplates+: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
  },
  // Settings for the collector's own internal telemetry.
  telemetry: {
    // Resource attributes rendered into config.service.telemetry.resource.attributes.
    resourceAttributes: {
      // Resource attributes the chart attaches by default. Set enabled to false to drop one.
      withDefault(default): { telemetry+: { resourceAttributes+: { default: default } } },
      // Resource attributes the chart attaches by default. Set enabled to false to drop one.
      //
      // **Note:** This function merges passed data with existing values
      withDefaultMixin(default): { telemetry+: { resourceAttributes+: { default+: default } } },
      // Extra resource attributes. A name that matches one in default replaces it.
      withExtra(extra): { telemetry+: { resourceAttributes+: { extra: extra } } },
      // Extra resource attributes. A name that matches one in default replaces it.
      //
      // **Note:** This function merges passed data with existing values
      withExtraMixin(extra): { telemetry+: { resourceAttributes+: { extra+: extra } } },
    },
    // Resource attributes rendered into config.service.telemetry.resource.attributes.
    withResourceAttributes(resourceAttributes): { telemetry+: { resourceAttributes: resourceAttributes } },
    // Resource attributes rendered into config.service.telemetry.resource.attributes.
    //
    // **Note:** This function merges passed data with existing values
    withResourceAttributesMixin(resourceAttributes): { telemetry+: { resourceAttributes+: resourceAttributes } },
  },
  withAdditionalLabels(additionalLabels): { additionalLabels: additionalLabels },
  // **Note:** This function merges passed data with existing values
  withAdditionalLabelsMixin(additionalLabels): { additionalLabels+: additionalLabels },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // When not empty, will be used instead of config. Presets will be merged in the same way they are for config.
  withAlternateConfig(alternateConfig): { alternateConfig: alternateConfig },
  // When not empty, will be used instead of config. Presets will be merged in the same way they are for config.
  //
  // **Note:** This function merges passed data with existing values
  withAlternateConfigMixin(alternateConfig): { alternateConfig+: alternateConfig },
  withAnnotations(annotations): { annotations: annotations },
  // **Note:** This function merges passed data with existing values
  withAnnotationsMixin(annotations): { annotations+: annotations },
  // Override the default apiVersion for custom controllers or testing new API versions. Applies to daemonset, deployment, and statefulset modes.
  withApiVersion(apiVersion): { apiVersion: apiVersion },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  withClusterRole(clusterRole): { clusterRole: clusterRole },
  // **Note:** This function merges passed data with existing values
  withClusterRoleMixin(clusterRole): { clusterRole+: clusterRole },
  // OpenTelemetry Collector executable
  withCommand(command): { command: command },
  // OpenTelemetry Collector executable
  //
  // **Note:** This function merges passed data with existing values
  withCommandMixin(command): { command+: command },
  // Configuration that applies to both standalone and agent collector. Overwritable by standalone and agent specific configs.
  withConfig(config): { config: config },
  withConfigMap(configMap): { configMap: configMap },
  // **Note:** This function merges passed data with existing values
  withConfigMapMixin(configMap): { configMap+: configMap },
  // Configuration that applies to both standalone and agent collector. Overwritable by standalone and agent specific configs.
  //
  // **Note:** This function merges passed data with existing values
  withConfigMixin(config): { config+: config },
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // Allowed values: `"ClusterFirst"`, `"ClusterFirstWithHostNet"`, `"Default"`, `"None"`, `""`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  withEnableConfigChecksumAnnotation(enableConfigChecksumAnnotation): { enableConfigChecksumAnnotation: enableConfigChecksumAnnotation },
  // Usually used when using Opentelemetry-collector as a subchart.
  withEnabled(enabled): { enabled: enabled },
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  withExtraEnvs(extraEnvs): { extraEnvs: if std.isArray(v=extraEnvs) then extraEnvs else [extraEnvs] },
  withExtraEnvsFrom(extraEnvsFrom): { extraEnvsFrom: if std.isArray(v=extraEnvsFrom) then extraEnvsFrom else [extraEnvsFrom] },
  // **Note:** This function appends passed data to existing values
  withExtraEnvsFromMixin(extraEnvsFrom): { extraEnvsFrom+: if std.isArray(v=extraEnvsFrom) then extraEnvsFrom else [extraEnvsFrom] },
  // **Note:** This function appends passed data to existing values
  withExtraEnvsMixin(extraEnvs): { extraEnvs+: if std.isArray(v=extraEnvs) then extraEnvs else [extraEnvs] },
  withExtraManifests(extraManifests): { extraManifests: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  // **Note:** This function appends passed data to existing values
  withExtraManifestsMixin(extraManifests): { extraManifests+: if std.isArray(v=extraManifests) then extraManifests else [extraManifests] },
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Override fully qualified app name.
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  withHostPID(hostPID): { hostPID: hostPID },
  withHttproute(httproute): { httproute: httproute },
  // **Note:** This function merges passed data with existing values
  withHttprouteMixin(httproute): { httproute+: httproute },
  // Image use in both standalone and agent configs
  withImage(image): { image: image },
  // Image use in both standalone and agent configs
  //
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  withInternalTelemetryViaOTLP(internalTelemetryViaOTLP): { internalTelemetryViaOTLP: internalTelemetryViaOTLP },
  // **Note:** This function merges passed data with existing values
  withInternalTelemetryViaOTLPMixin(internalTelemetryViaOTLP): { internalTelemetryViaOTLP+: internalTelemetryViaOTLP },
  withLifecycleHooks(lifecycleHooks): { lifecycleHooks: lifecycleHooks },
  // **Note:** This function merges passed data with existing values
  withLifecycleHooksMixin(lifecycleHooks): { lifecycleHooks+: lifecycleHooks },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Allowed values: `"daemonset"`, `"deployment"`, `"statefulset"`, `""`
  withMode(mode): { mode: mode },
  // Override name of the chart used in Kubernetes object names.
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Name of the namespace to deploy the resources into.
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodLabels(podLabels): { podLabels: podLabels },
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodMonitor(podMonitor): { podMonitor: podMonitor },
  // **Note:** This function merges passed data with existing values
  withPodMonitorMixin(podMonitor): { podMonitor+: podMonitor },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  withPorts(ports): { ports: ports },
  // **Note:** This function merges passed data with existing values
  withPortsMixin(ports): { ports+: ports },
  withPresets(presets): { presets: presets },
  // **Note:** This function merges passed data with existing values
  withPresetsMixin(presets): { presets+: presets },
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withPrometheusRule(prometheusRule): { prometheusRule: prometheusRule },
  // **Note:** This function merges passed data with existing values
  withPrometheusRuleMixin(prometheusRule): { prometheusRule+: prometheusRule },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  withResizePolicy(resizePolicy): { resizePolicy: if std.isArray(v=resizePolicy) then resizePolicy else [resizePolicy] },
  // **Note:** This function appends passed data to existing values
  withResizePolicyMixin(resizePolicy): { resizePolicy+: if std.isArray(v=resizePolicy) then resizePolicy else [resizePolicy] },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // When true, deprecated component names (processors and resourcedetection detectors) are rewritten in the generated config.
  withRewriteDeprecatedComponentNames(rewriteDeprecatedComponentNames): { rewriteDeprecatedComponentNames: rewriteDeprecatedComponentNames },
  withRollout(rollout): { rollout: rollout },
  // **Note:** This function merges passed data with existing values
  withRolloutMixin(rollout): { rollout+: rollout },
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  withShareProcessNamespace(shareProcessNamespace): { shareProcessNamespace: shareProcessNamespace },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  withStatefulset(statefulset): { statefulset: statefulset },
  // **Note:** This function merges passed data with existing values
  withStatefulsetMixin(statefulset): { statefulset+: statefulset },
  // Settings for the collector's own internal telemetry.
  withTelemetry(telemetry): { telemetry: telemetry },
  // Settings for the collector's own internal telemetry.
  //
  // **Note:** This function merges passed data with existing values
  withTelemetryMixin(telemetry): { telemetry+: telemetry },
  // Grace period in seconds for pod termination.
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withUseGOMEMLIMIT(useGOMEMLIMIT): { useGOMEMLIMIT: useGOMEMLIMIT },
}
