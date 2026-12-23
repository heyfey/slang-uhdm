module k #(parameter int Width = 1, parameter logic [Width-1:0] ConstVal = '0) (output logic [Width-1:0] out_o);
  assign out_o = ConstVal;
endmodule
module ip #(parameter logic [7:0] A = '0, parameter logic [7:0] B = '0) (output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t S = '{a: A, b: B};
  k #(.Width(16), .ConstVal(16'(S))) u (.out_o(o));
endmodule
module top (output logic [15:0] o);
  ip #(.A(8'h81), .B(8'h42)) u_ip (.o);
endmodule
