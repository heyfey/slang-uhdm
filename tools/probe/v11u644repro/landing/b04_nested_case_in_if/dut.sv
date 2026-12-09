package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic [1:0] s, input logic e, output logic [3:0] o);
  function automatic t_t f(input logic [1:0] a, input logic en);
    f = 4'd0;
    if (en) begin
      case (a)
        2'd0: f = 4'd1;
        2'd1: begin
          case (a[0])
            1'b1: f = 4'd7;
          endcase
        end
      endcase
    end
  endfunction
  assign o = f(s, e);
endmodule
