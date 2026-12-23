package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t_t;
  parameter t_t ISO = '{sel: 2'd1, addr: 4'd3};
endpackage
module cfg import p::*; (output logic [2:0] q);
  for (genvar k = 0; k < 3; k++) begin : g
    if (ISO == 6'd19) begin : h
      assign q[k] = 1'b1;
    end else begin : n
      assign q[k] = 1'b0;
    end
  end
endmodule
module dut(output logic [8:0] q);
  cfg u0(.q(q[2:0]));
  cfg u1(.q(q[5:3]));
  cfg u2(.q(q[8:6]));
endmodule
