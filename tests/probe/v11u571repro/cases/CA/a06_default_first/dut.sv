module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      default:     f = 4'd9;
      8'bz0000000: f = 4'd0;
      8'b00011111: f = 4'd5;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule
