module leaf(output logic [7:0] y);
  function automatic logic [6:0] f(input int x);
    f = x + 2;
  endfunction
  localparam P = f(3);
  if (P != 0) begin : g_y
    assign y = 1;
  end
endmodule
module mid(output logic [7:0] y);
  leaf l(.y(y));
endmodule
module dut(output logic [7:0] y);
  mid m(.y(y));
endmodule
