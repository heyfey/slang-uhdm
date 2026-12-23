// pass 571 CZ: a hex item whose first digit is `z`.
module dut(output logic [7:0] o);
  function [7:0] f;
    input [7:0] k;
    casez (k)
      8'hz0: f = 8'd1;
      8'h1f: f = 8'd5;
      default: f = 8'd9;
    endcase
  endfunction
  assign o = f(8'h1f);
endmodule
