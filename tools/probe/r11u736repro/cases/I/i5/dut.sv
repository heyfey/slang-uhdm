package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } pa_t;
  parameter pa_t PS = '{ sel: 2'd1, addr: 4'd3 };
endpackage
module m import p::*; (output logic [1:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    localparam pa_t X = '{ sel: 2'd0, addr: 4'(k) };
    if (X == PS) begin : gi
      assign o[k] = 1'b1;
    end else begin : ge
      assign o[k] = 1'b0;
    end
  end
endmodule
module top(output logic [1:0] o);
  m u(.o(o));
endmodule
