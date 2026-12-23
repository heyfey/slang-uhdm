// r11u495 grid SN, cell sn03: an INTERFACE body's unpacked signals sized by
// the interface parameter, instantiated with an override.
interface sn03_if #(parameter int N = 2) ();
  logic [7:0] d [N];
  wire  [7:0] w [N];
  modport mp (input d);
endinterface
module sn03_iface_sig (input logic [7:0] a, output logic [7:0] o);
  sn03_if #(.N(3)) bus ();
  assign bus.d[0] = a;
  assign o = bus.d[0];
endmodule
