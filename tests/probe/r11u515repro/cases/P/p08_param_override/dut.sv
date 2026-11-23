module child #(parameter P = 0)(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  localparam Q = f(P);
  if (Q != 0) begin : g_y
    assign y = 1;
  end
endmodule
module dut(output logic [7:0] y, output logic [7:0] z);
  child #(.P(3)) a(.y(y));
  child #(.P(5)) b(.y(z));
endmodule
