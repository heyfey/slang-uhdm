// v11u500 attack: interface signal declared over the interface's type parameter, $bits in an interface localparam.
interface dbus #(parameter type d_t = logic [5:0]);
  d_t data;
  localparam int DW = $bits(data);
endinterface
module dut(output logic o);
  dbus b0 ();
  dbus #(.d_t(logic [2:0])) b1 ();
  assign o = b0.data[0] | b1.data[0];
endmodule
