package pk;
class types;
  typedef bit [7:0] sv_a_t[int];
  sv_a_t q;
endclass
endpackage
module top; initial begin pk::types p = new; end endmodule
