module top;
  for (genvar i = 0; i < 3; i++) begin : g
    class e;
      int blks[string];
    endclass
    class b;
      local b blks[int unsigned];
      function void get(ref e blks[$]);
        foreach (this.blks[k]) $display(k);
      endfunction
    endclass
  end
endmodule
