package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    p::t r;
    always_comb begin
      r = x;
      r.b = 1'b1;
    end
    assign y = r;
  end else begin : gn
    assign y = x;
  end
endmodule
