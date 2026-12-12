module top(output logic [7:0] wa);
  task automatic t(output logic [7:0] o);
    o = $bits(4'h1);
  endtask
  always_comb t(wa);
endmodule
