module top;
  process p;
  initial begin
    fork
      p = process::self();
    join_none
  end
endmodule
