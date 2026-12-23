package p;
  parameter bit [1:0] S = 1;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t_t;
  parameter t_t A [2] = '{ '{sel: S, addr: 4'd1}, '{sel: S, addr: 4'd2} };
  parameter t_t ISO = '{sel: S, addr: 4'd3};
endpackage
module cfg import p::*; (output logic [1:0] q);
  for (genvar k = 0; k < 2; k++) begin : g
    if (k == ISO.addr) begin : h
      assign q[k] = 1'b1;
    end else begin : n
      assign q[k] = 1'b0;
    end
  end
endmodule
module dut(output logic [1:0] q);
  cfg u(.q(q));
endmodule
