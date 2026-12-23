package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t_t;
  parameter logic [5:0] ISO = '{default: 1'b1};
endpackage
module cfg import p::*; (output logic q);
  if (ISO == 6'd19) begin : h
    assign q = 1'b1;
  end else begin : n
    assign q = 1'b0;
  end
endmodule
module dut(output logic q);
  cfg u(.q(q));
endmodule
