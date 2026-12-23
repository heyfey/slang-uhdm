// pass 571 CZ: casex, first item begins with `x`.
module dut(output logic [1:0] o);
  function [1:0] f;
    input [3:0] v;
    casex (v)
      4'bxxx1: f = 2'd3;
      4'b0010: f = 2'd2;
      default: f = 2'd0;
    endcase
  endfunction
  assign o = f(4'b0010);
endmodule
