module csr #(parameter RV = 0) (output logic [4:0] o);
  assign o = RV;
endmodule
module top (output logic [4:0] o);
  typedef struct packed {logic a; logic [1:0] m; logic b; logic c;} s_t;
  localparam s_t R = '{a: 1'b0, m: 2'b00, b: 1'b0, c: 1'b1};
  csr #(.RV({R})) u(.o);
endmodule
