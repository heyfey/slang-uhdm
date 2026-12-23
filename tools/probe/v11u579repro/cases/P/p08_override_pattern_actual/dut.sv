package pk;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
endpackage
module child import pk::*; #(parameter cfg_t P = '{F: 16'h1111, T: 8'd5}) (output logic [3:0] o);
  assign o = P.F[7:4];
endmodule
module dut (output logic [3:0] o);
  child #(.P('{F: 16'hABCD, T: 8'd9})) u (.o(o));
endmodule
