package q;
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } qp_t;
endpackage
module leaf #(parameter int N = 1) (output logic [7:0] a, output logic [3:0] b, output logic [7:0] c);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  typedef struct packed { pr_t in; logic [1:0] t; } out_t;
  localparam pr_t P = '{hi: 8'd3, lo: 4'd2};
  localparam out_t O = '{in: '{hi: 8'd9, lo: 4'd1}, t: 2'd1};
  localparam q::qp_t Q = '{hi: 8'd4, lo: 4'd5};
  assign a = P.hi;
  assign b = P.lo;
  assign c = O.in.hi + Q.hi;
endmodule
module mid(output logic [7:0] a [2], output logic [3:0] b [2], output logic [7:0] c [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    leaf #(.N(i)) u(.a(a[i]), .b(b[i]), .c(c[i]));
  end
endmodule
module one(output logic [7:0] a);
  typedef struct packed { logic [7:0] hi; logic [3:0] lo; } pr_t;
  localparam pr_t P = '{hi: 8'd6, lo: 4'd2};
  assign a = P.hi;
endmodule
module dut(output logic [7:0] a0, output logic [3:0] b0, output logic [7:0] c0,
           output logic [7:0] a1, output logic [3:0] b1, output logic [7:0] c1,
           output logic [7:0] ma [2], output logic [3:0] mb [2], output logic [7:0] mc [2],
           output logic [7:0] s);
  leaf u0(.a(a0), .b(b0), .c(c0));
  leaf #(.N(2)) u1(.a(a1), .b(b1), .c(c1));
  mid m(.a(ma), .b(mb), .c(mc));
  one o(.a(s));
endmodule
