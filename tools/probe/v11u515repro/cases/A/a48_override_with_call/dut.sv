module child #(parameter P = 1)(output logic [7:0] y);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
module dut(output logic [7:0] y);
  function automatic logic [3:0] g(input int x);
    g = x + 1;
  endfunction
  child #(.P(g(5))) a(.y(y));
endmodule
