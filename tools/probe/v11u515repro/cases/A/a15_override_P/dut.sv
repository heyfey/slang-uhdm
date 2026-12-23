module child(output logic [7:0] y);
  function automatic logic [3:0] f(input int x);
    f = x + 1;
  endfunction
  parameter P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
module dut(output logic [7:0] y, output logic [7:0] z);
  child #(.P(200)) a(.y(y));
  child b(.y(z));
endmodule
