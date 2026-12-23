module dut(output int y);
  function automatic string f(int x);
    string s;
    s = "ab";
    return s;
  endfunction
  localparam string S = f(1);
  assign y = S.len();
endmodule
