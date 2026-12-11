package br.com.helpdesk.category.repository;

import br.com.helpdesk.category.domain.Category;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoryRepository extends JpaRepository<Category, UUID> {

    List<Category> findByParentIsNullAndActiveTrueOrderByNameAsc();

    List<Category> findByParentIdAndActiveTrueOrderByNameAsc(UUID parentId);
}
