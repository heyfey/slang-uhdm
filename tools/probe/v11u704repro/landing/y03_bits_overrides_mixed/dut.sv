package p;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
  typedef struct packed { logic [1:0][7:0] a; logic v; } ar_t;
endpackage
module ext #(parameter int W = 1, parameter int V = W + 1, parameter int U = 3)
            (input logic [W-1:0] in_i, output logic [31:0] out_o);
  logic [V-1:0] t;
  logic [U-1:0] s;
  assign t = '0;
  assign s = '0;
  assign out_o = 32'(in_i) ^ 32'(t) ^ 32'(s);
endmodule
module top #(parameter int N = 2)
  (input p::kd_t [N-1:0] v, input p::kd_t s, input p::ar_t r, input p::ar_t [1:0] q, input logic [5:0] plain,
   input logic [N-1:0][3:0] vec, output logic [31:0] o [10]);
  p::kd_t [N-1:0] loc;
  assign loc = v;
  ext #(.W($bits(v[0].data))) u0 (.in_i(v[0].data), .out_o(o[0]));
  ext #(.W($bits(s.data)), .U($bits(q[1].a))) u1 (.in_i(s.data), .out_o(o[1]));
  ext #(.W($bits(r.a[1]))) u2 (.in_i(r.a[1]), .out_o(o[2]));
  ext #(.W($bits(plain))) u3 (.in_i(plain), .out_o(o[3]));
  ext #(.W($bits(p::kd_t))) u4 (.in_i(s), .out_o(o[4]));
  ext #(.W($bits(loc[1].data))) u5 (.in_i(loc[1].data), .out_o(o[5]));
  ext #(.W($bits(vec[0]))) u6 (.in_i(vec[0]), .out_o(o[6]));
  ext #(.W($bits(v[0].data) + 1)) u7 (.in_i({1'b0, v[0].data}), .out_o(o[7]));
  for (genvar k = 0; k < N; k++) begin : g
    ext #(.W($bits(v[k].data))) ug (.in_i(v[k].data), .out_o(o[8 + k]));
    if (k == 0) begin : first
      logic [31:0] w;
      ext #(.W($bits(q[k].a[1])), .U($bits(v[k]))) uf (.in_i(q[k].a[1]), .out_o(w));
    end
  end
endmodule
