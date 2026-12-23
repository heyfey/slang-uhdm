package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef t ta;
  typedef ta taa;
  typedef logic [3:0] w_t;
  typedef struct packed { w_t a; reg b; } tw;
  typedef struct packed { logic [1:0][1:0] a; logic b; } tpd;
  typedef struct packed signed { logic [3:0] a; logic b; } tsg;
  typedef struct packed { logic [3:0] a; logic [1:0] e; } tenumless;
  typedef struct { logic [3:0] a; logic b; } tu;
endpackage
module child(input logic [4:0] x, output logic [4:0] y);
  if (1) begin : gb
    p::t r;
    assign r = x;
    assign y = r;
  end
endmodule
module dut(input logic [4:0] x, output logic [4:0] y0, y1);
  child c0(.x(x), .y(y0));
  child c1(.x(~x), .y(y1));
endmodule
