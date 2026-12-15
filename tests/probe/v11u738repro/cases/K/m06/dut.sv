`define SIG(NAME_) logic NAME_;
package pk;
  `SIG(p)
  logic z;
endpackage
module dut (input logic a, output logic o);
  assign o = a;
endmodule
