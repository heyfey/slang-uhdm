module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input int k);
    casez (k)
      8'hFF:    f = 4'd1;
      32'hz000_0000: f = 4'd0;
      default:  f = 4'd9;
    endcase
  endfunction
  assign o = f(8'sb11111111);
endmodule
