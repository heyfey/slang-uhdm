module y04 #(parameter int N = 2);
  if (N > 1) begin : g
    $info("N is %0d", N);
  end
  for (genvar i = 0; i < N; i++) begin : h
    (* keep *) logic [3:0] arr [2];
    $warning("iteration");
  end
  class box #(type T);
    T v;
    function T get(); return v; endfunction
  endclass
  box #(int) b;
endmodule
