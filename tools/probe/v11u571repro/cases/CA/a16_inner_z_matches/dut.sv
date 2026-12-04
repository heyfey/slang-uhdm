module dut(output logic [3:0] o, output logic [3:0] p);
  function automatic logic [3:0] f(input logic [3:0] k);
    casez (k)
      4'b1zzz: f = 4'd7;
      4'bz000: f = 4'd0;
      default: f = 4'd9;
    endcase
  endfunction
  assign o = f(4'b0001);
  assign p = f(4'b1000);
endmodule
