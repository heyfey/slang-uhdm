module dut(input int a, output int y);
  typedef logic [3:0] nib_t;
  function automatic int f(int x);
    logic [1:0][3:0] pk;
    nib_t nb;
    nib_t na [2];
    bit [7:0] ba [string];
    begin
      logic [1:0][3:0] pkb;
      nib_t nbb [2];
      pkb = x;
      nbb[0] = pkb[0];
      pk = pkb;
    end
    nb = pk[1];
    na[1] = nb;
    ba["k"] = na[1];
    return ba["k"];
  endfunction
  assign y = f(a);
endmodule
