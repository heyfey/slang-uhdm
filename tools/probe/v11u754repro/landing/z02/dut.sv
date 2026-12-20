package c_pkg;
  typedef enum { CRC_8, CRC_16, CRC_32 } crc_e;
  typedef enum { SEL_BIN, SEL_HOT } sel_e;
endpackage
interface crc_if import c_pkg::*; #(
  parameter crc_e CRC_TYPE = CRC_32,
  parameter int   W        = 8
) ();
  logic [W-1:0] d;
  function automatic logic [W-1:0] step(logic [W-1:0] a);
    return a ^ d;
  endfunction
endinterface
interface sel_if import c_pkg::*; #(
  parameter type  DATA_TYPE = logic [3:0],
  parameter sel_e SEL       = SEL_BIN,
  parameter int   N         = 2
) ();
  function automatic DATA_TYPE mux(logic [N-1:0] s, DATA_TYPE [N-1:0] v);
    return v[s[0]];
  endfunction
  function automatic DATA_TYPE pass(DATA_TYPE v);
    return v;
  endfunction
endinterface
module user import c_pkg::*; #(parameter sel_e US = SEL_HOT) (input logic [3:0] a, input logic [3:0] b, input logic s, output logic [3:0] y);
  sel_if #(.DATA_TYPE(logic [3:0]), .SEL(US)) u_sel ();
  assign y = u_sel.mux({1'b0, s}, {b, a});
endmodule
module top (input logic [3:0] a, input logic [3:0] b, input logic s, output logic [3:0] y, output logic [3:0] z);
  user u0 (.a, .b, .s, .y(y));
  user #(.US(c_pkg::SEL_BIN)) u1 (.a, .b, .s, .y(z));
endmodule
