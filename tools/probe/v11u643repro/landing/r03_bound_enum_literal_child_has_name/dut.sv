module child #(parameter longint B = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid (input logic [7:0] d, output logic wr);
  typedef enum logic [3:0] {A = 4'd3, B = 4'd7} e_t;
  logic [B:0] v;
  assign v = d;
  child u (.w(v[0]), .ow(wr));
endmodule
module dut (input logic [7:0] d, output logic wr);
  mid u_mid (.*);
endmodule
