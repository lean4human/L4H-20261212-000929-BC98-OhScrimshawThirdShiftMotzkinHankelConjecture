import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨motzkin, hzero, hstep, hfactor⟩
  have hval0 : (motzkin 0).eval (1 : ℤ) = 1 := by
    simp [hzero]
  have hval1 : (motzkin 1).eval (1 : ℤ) = 1 := by
    have h := congrArg (Polynomial.eval (1 : ℤ)) (hstep 0)
    simpa [Fin.sum_univ_succ, hval0] using h
  have hval2 : (motzkin 2).eval (1 : ℤ) = 2 := by
    have h := congrArg (Polynomial.eval (1 : ℤ)) (hstep 1)
    simpa [Fin.sum_univ_succ, hval0, hval1] using h
  have hval3 : (motzkin 3).eval (1 : ℤ) = 4 := by
    have h := congrArg (Polynomial.eval (1 : ℤ)) (hstep 2)
    simpa [Fin.sum_univ_succ, hval0, hval1, hval2] using h
  obtain ⟨c, g, hdet, _, _, _⟩ := hfactor 1 (by decide)
  have h := congrArg (Polynomial.eval (1 : ℤ)) hdet
  simp [hval3] at h
