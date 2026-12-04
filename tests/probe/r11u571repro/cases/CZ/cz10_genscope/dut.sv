// pass 571 CZ: the call sits in a generate block.
module dut(output logic [3:0] o);
  function [3:0] f;
    input [7:0] k;
    casez (k)
      8'bzzzzzzz0: f = 4'd0;
      8'b00011111: f = 4'd5;
      default:     f = 4'd9;
    endcase
  endfunction
  if (1) begin : g
    assign o = f(8'b00011111);
  end
endmodule
