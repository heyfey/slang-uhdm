package p;
  class b; endclass
  class owner;
    typedef b q_t[$];
    typedef b fix_t[2];
    typedef b dyn_t[];
    typedef int iq_t[$];
    q_t mine;
    function void g(q_t arg);
      q_t loc;
      fix_t loc2;
      mine = arg;
    endfunction
  endclass
  class late;
    owner::q_t member;
    static function void f();
      owner::q_t v;
      owner::iq_t n;
      owner::q_t per[string];
      int k;
      k = 0;
    endfunction
    task t(input int z);
      owner::q_t v2;
      owner::dyn_t all[int];
      int k;
      k = z;
    endtask
  endclass
endpackage
module top; endmodule
