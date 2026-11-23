module dut(output logic [7:0] y);
  function automatic string f(input int x);
    f = "ab";
  endfunction
  localparam P = f(3);
  if (P == "ab") begin : g_y
    assign y = 1;
  end
endmodule
