package p;
  typedef struct packed { logic [7:0] w; logic [7:0] d; } cfg_t;
endpackage
module child #(parameter int P = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter p::cfg_t P = '{w: 8'd5, d: 8'd2}) (input logic [5:0] d, output logic wr);
  logic [P.w:0] v;
  assign v = d;
  child u (.w(v[0]), .ow(wr));
endmodule
module dut (input logic [5:0] d, output logic wr);
  mid u_mid (.*);
endmodule
