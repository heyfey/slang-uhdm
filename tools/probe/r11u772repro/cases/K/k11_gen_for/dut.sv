package p;
  typedef bit [3:0] f_t;
  parameter f_t A = (1<<1);
  parameter f_t E = (1<<2);
  parameter f_t B = E+2;
endpackage
import p::*;
module top(input f_t x, output logic [2:0] y);
  for (genvar g = 0; g < 3; g++) begin : gl
    function automatic logic m(f_t v);
      case (v)
        A: return 1'b0;
        B: return 1'b1;
        default: return 1'b0;
      endcase
    endfunction
    assign y[g] = m(x);
  end
endmodule
