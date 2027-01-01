interface a_if #(parameter PARAM = 0) ();
  logic [7:0] long_name;
  modport source (output long_name);
  modport sink (input long_name);
endinterface
module top #(parameter N = 4) (input clk);
  a_if #(.PARAM(1)) tl_intf [N] ();
endmodule
