module csr #(parameter int unsigned Width = 32, parameter bit [Width-1:0] RV = '0) (output logic [Width-1:0] o);
  assign o = RV;
endmodule
module mid #(parameter int unsigned W = 5) (output logic [4:0] o);
  typedef struct packed {logic a; logic [1:0] m; logic b; logic c;} s_t;
  localparam s_t R = '{a: 1'b0, m: 2'b00, b: 1'b0, c: 1'b1};
  csr #(.Width(W), .RV({R})) u(.o);
endmodule
module top (output logic [4:0] o1, output logic [4:0] o2);
  mid m1(.o(o1));
  mid #(.W(5)) m2(.o(o2));
endmodule
