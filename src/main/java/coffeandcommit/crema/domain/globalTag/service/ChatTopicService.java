package coffeandcommit.crema.domain.globalTag.service;

import coffeandcommit.crema.domain.globalTag.entity.ChatTopic;
import coffeandcommit.crema.domain.globalTag.enums.TopicNameType;
import coffeandcommit.crema.domain.globalTag.repository.ChatTopicRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ChatTopicService {

    private final ChatTopicRepository chatTopicRepository;

    @Transactional
    public ChatTopic getOrCreate(TopicNameType topicName) {
        return chatTopicRepository.findByTopicName(topicName)
                .orElseGet(() -> chatTopicRepository.save(
                        ChatTopic.builder().topicName(topicName).build()
                ));
    }
}
