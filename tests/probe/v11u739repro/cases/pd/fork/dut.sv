package pk;
  typedef logic [19:0] w20_t;
  class user_c;
    task t();
      w20_t a;
      fork
        begin
          w20_t b;
          b = a;
        end
        begin
          w20_t c;
          c = a;
        end
      join
    endtask
  endclass
endpackage
module top;
endmodule
