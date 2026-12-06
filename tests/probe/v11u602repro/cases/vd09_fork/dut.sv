module top(output int o);
  initial fork
    begin
      int la [2:-1];
      la[0] = 1;
      o = la[0];
    end
  join
endmodule
