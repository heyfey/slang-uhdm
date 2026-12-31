class K;
  int q;
  int d[];
  task t();
    begin
      this.d = new[3];
      randsequence(go) go : { q = 4; }; endsequence
    end
  endtask
endclass
module top;
  K k;
  initial begin k = new; k.t(); end
endmodule
