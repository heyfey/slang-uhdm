package q;
  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction
endpackage
module dut #(parameter logic [7:0] P = 8'h3C) (output logic [7:0] o);
  assign o = q::g(P) ^ 8'd1;
endmodule
