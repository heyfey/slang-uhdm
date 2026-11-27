module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] g);
    begin : blk
      logic [3:0] d;
      d[3:1] = g[2:0];
      d[0] = g[3];
      return d;
    end
  endfunction
  assign y = f(4'b1000);
endmodule
