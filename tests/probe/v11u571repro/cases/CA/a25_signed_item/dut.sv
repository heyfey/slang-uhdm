module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      8'sb00000001: f = 4'd1;
      8'sbz0000000: f = 4'd0;
      default:      f = 4'd9;
    endcase
  endfunction
  assign o = f(8'h1F);
endmodule
