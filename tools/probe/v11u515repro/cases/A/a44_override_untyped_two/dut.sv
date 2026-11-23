module child #(parameter P = f(3))(output logic [7:0] y);
  function automatic logic [3:0] f(input int x);
    f = x + 1;
  endfunction
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
module dut(output logic [7:0] y, output logic [7:0] z);
  child #(.P(9)) a(.y(y));
  child b(.y(z));
endmodule
