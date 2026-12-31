class C;
  int n;
  task run();
    begin : blk
      randsequence (top_p)
        top_p : a | b ;
        a : { n = 1; } ;
        b : { n = 2; } ;
      endsequence
    end
  endtask
endclass
module top;
  C c;
  initial begin
    c = new;
    c.run();
  end
endmodule
