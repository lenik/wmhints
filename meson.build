project('wmhints', 'c',
  version : '0.2.0',
  default_options : [
    'warning_level=2',
    'c_std=c11',
  ],
)

glib_dep = dependency('glib-2.0', required : true)
x11_dep = dependency('x11', required : true)
bas_dep = dependency('bas-c', required : true, method : 'pkg-config')

conf = configuration_data()
conf.set_quoted('PACKAGE_VERSION', meson.project_version())
configure_file(
  output : 'config.h',
  configuration : conf,
)

inc = include_directories('.')

executable('wmhints',
  ['wmhints.c', 'wmhints.h'],
  dependencies : [glib_dep, x11_dep, bas_dep],
  include_directories : inc,
  c_args : ['-DLOGGER_NAME=wmhints'],
  install : true,
)

executable('window-decorations',
  'window-decorations.c',
  dependencies : [x11_dep],
  include_directories : inc,
  install : true,
)

install_man('wmhints.1', 'window-decorations.1')

install_data(
  'wmhints.bash',
  rename : 'wmhints',
  install_dir : get_option('datadir') / 'bash-completion' / 'completions',
  install_mode : 'rw-r--r--',
)

