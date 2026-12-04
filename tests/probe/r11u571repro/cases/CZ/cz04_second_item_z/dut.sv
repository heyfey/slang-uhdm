// pass 571 CZ: the first item does not match, the second begins with `z`.
module dut(output logic [3:0] o);
  function [3:0] f;
    input [7:0] k;
    casez (k)
      8'b00000001: f = 4'd1;
      8'bzzzzzzz0: f = 4'd0;
      8'b00011111: f = 4'd5;
      default:     f = 4'd9;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule
