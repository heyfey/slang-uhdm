package pk;
  typedef logic [2:0] size_t;
endpackage
module child #(parameter int P = pk::size_t'(9)) (output logic [3:0] o);
  assign o = P;
endmodule
module dut (output logic [3:0] o);
  child u (.o(o));
endmodule
