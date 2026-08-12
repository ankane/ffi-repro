require "ffi"

module CApi
  extend ::FFI::Library
  ffi_lib "sqlite3"

  attach_function :sqlite3_mprintf, [:string, :varargs], :pointer
end

p CApi.sqlite3_mprintf("%s", :string, "hello").read_string
